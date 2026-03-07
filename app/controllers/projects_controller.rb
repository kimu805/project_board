class ProjectsController < ApplicationController
  before_action :require_login
  before_action :set_project, only: %i[ show edit update destroy update_memo ]

  # GET /projects/timeline
  def timeline
    @timeline = ProjectTimeline.new(current_user.projects)
  end

  # GET /projects or /projects.json
  def index
    @filtering = filter_params.values.any?(&:present?)
    @projects = current_user.projects.filter_by(filter_params)
    @status_counts = {
      active:    @projects.count(&:active?),
      upcoming:  @projects.count(&:upcoming?),
      completed: @projects.count(&:completed?)
    }
  end

  # GET /projects/1 or /projects/1.json
  def show
  end

  # GET /projects/new
  def new
    @project = current_user.projects.build
  end

  # GET /projects/1/edit
  def edit
  end

  # POST /projects or /projects.json
  def create
    @project = current_user.projects.build(project_params)

    respond_to do |format|
      if @project.save
        format.html { redirect_to @project, notice: "案件を登録しました。" }
        format.json { render :show, status: :created, location: @project }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @project.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /projects/1 or /projects/1.json
  def update
    respond_to do |format|
      if @project.update(project_params)
        format.html { redirect_to @project, notice: "案件を更新しました。", status: :see_other }
        format.json { render :show, status: :ok, location: @project }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @project.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH /projects/1/update_memo
  def update_memo
    if @project.update(memo: params.expect(project: [:memo])[:memo])
      redirect_to @project, notice: "メモを保存しました"
    else
      redirect_to @project, alert: "メモの保存に失敗しました"
    end
  end

  # DELETE /projects/1 or /projects/1.json
  def destroy
    @project.destroy!

    respond_to do |format|
      format.html { redirect_to projects_path, notice: "案件を削除しました。", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_project
      @project = current_user.projects.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def project_params
      params.expect(project: [ :name, :client_name, :unit_price, :work_style, :start_date, :end_date, :tech_stack, :status, :memo, :role ])
    end

    def filter_params
      params.permit(:keyword, :status, :work_style, :min_price, :max_price)
    end
end
