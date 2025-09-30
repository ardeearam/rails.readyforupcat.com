class ReviewersController < ApplicationController
  before_action :set_reviewer, only: %i[ show edit update destroy ]

  # GET /reviewers or /reviewers.json
  def index
    @reviewers = Reviewer.all
  end

  # GET /reviewers/free-
  def show
  end

  # GET /reviewers/new
  def new
    @reviewer = Reviewer.new
  end

  # GET /reviewers/1/edit
  def edit
  end

  # POST /reviewers or /reviewers.json
  def create
    @reviewer = Reviewer.new(reviewer_params)

    respond_to do |format|
      if @reviewer.save
        format.html { redirect_to @reviewer, notice: "Reviewer was successfully created." }
        format.json { render :show, status: :created, location: @reviewer }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @reviewer.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /reviewers/1 or /reviewers/1.json
  def update
    respond_to do |format|
      if @reviewer.update(reviewer_params)
        format.html { redirect_to @reviewer, notice: "Reviewer was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @reviewer }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @reviewer.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /reviewers/1 or /reviewers/1.json
  def destroy
    @reviewer.destroy!

    respond_to do |format|
      format.html { redirect_to reviewers_path, notice: "Reviewer was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_reviewer
      id = params.expect(:id)
      if (Integer(id) rescue nil) 
        #TODO: redirect to slug
        @reviewer = Reviewer.find(id)
        redirect_to(reviewer_path(@reviewer.slug))
      else
        slug = id
        @reviewer = Reviewer.find_by_slug(slug)
      end
      
    end

    # Only allow a list of trusted parameters through.
    def reviewer_params
      params.expect(reviewer: [ :name, :description_html, :subtitle, :slug ])
    end
end
