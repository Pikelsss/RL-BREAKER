class GameSessionsController < ApplicationController
  before_action :set_game_session, only: %i[ show edit update destroy move ]

  # GET /game_sessions
  def index
    @game_sessions = GameSession.all
  end

  # GET /game_sessions/1
  def show
    @tiles = @game_session.tiles
    @player = @game_session.player
    @enemy = @game_session.enemy
  end

  # GET /game_sessions/new
  def new
    @game_session = GameSession.new
  end

  # GET /game_sessions/1/edit
  def edit
  end

  # POST /game_sessions
  def create
    @game_session = GameSession.new(game_session_params)

    respond_to do |format|
      if @game_session.save
        format.html { redirect_to @game_session, notice: "Game session was successfully created." }
        format.json { render :show, status: :created, location: @game_session }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @game_session.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /game_sessions/1
  def update
    respond_to do |format|
      if @game_session.update(game_session_params)
        format.html { redirect_to @game_session, notice: "Game session was successfully updated." }
        format.json { render :show, status: :ok, location: @game_session }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @game_session.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /game_sessions/1
  def destroy
    @game_session.destroy!

    respond_to do |format|
      format.html { redirect_to game_sessions_path, status: :see_other, notice: "Game session was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  # POST /game_sessions/:id/move
  def move
    direction = params[:direction]
    player = @game_session.player

    dx, dy = case direction
             when "north" then [0, -1]
             when "south" then [0, 1]
             when "west"  then [-1, 0]
             when "east"  then [1, 0]
             else [0, 0]
             end

    new_x = player.x + dx
    new_y = player.y + dy

    tile = @game_session.tiles.find_by(x: new_x, y: new_y)

    if tile&.tile_type == "floor"
      player.update!(x: new_x, y: new_y)
    end

    redirect_to game_session_path(@game_session)
  end

  private

    def set_game_session
      @game_session = GameSession.find(params[:id])
    end

    def game_session_params
      params.require(:game_session).permit(:name)
    end
end
