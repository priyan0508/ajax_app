class NotesController < ApplicationController
  before_action :set_note, only: [:show, :edit, :update, :destroy]

  
  def index
    @notes = Note.all
  end

  
  def show
  end

  
  def new
    @note = Note.new
  end

  
  def edit
    respond_to do |format|
      format.html { redirect_to notes_path, notice: "Note was successfully created." }
      format.js 
    end
  end

  
def create
  @note = Note.new(note_params)

  respond_to do |format|
    if @note.save
      format.html { redirect_to notes_path, notice: "Note was successfully created." }
      format.js
    else
      format.html { render :new, status: :unprocessable_entity }
      format.js
    end
  end
end



def update
  @note = Note.find(params[:id])
  if @note.update(note_params)
    respond_to do |format|
      format.js   # update.js.erb
    end
  end
end

def destroy
  @note = Note.find(params[:id])
  @note.destroy
  respond_to do |format|
    format.js   # destroy.js.erb
  end
end


  private
    
    def set_note
      @note = Note.find(params[:id])
    end

    
    def note_params
      params.require(:note).permit(:title, :body)
    end
end
