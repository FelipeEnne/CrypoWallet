require "application_system_test_case"

class CoinsTest < ApplicationSystemTestCase
  setup do
    @coin = coins(:one)
  end

  test "visiting the index" do
    visit coins_url
    assert_selector "h1", text: "Moedas"
  end

  test "creating a Coin" do
    visit coins_url
    click_on "Nova Moeda"

    fill_in "Sigla", with: @coin.acronym
    fill_in "Descrição", with: @coin.description
    fill_in "URL da Imagem", with: @coin.url_image
    click_on "Criar Moeda"

    assert_text "Coin was successfully created"
    click_on "Voltar"
  end

  test "updating a Coin" do
    visit coins_url
    click_on "Editar", match: :first

    fill_in "Sigla", with: @coin.acronym
    fill_in "Descrição", with: @coin.description
    fill_in "URL da Imagem", with: @coin.url_image
    click_on "Atualizar Moeda"

    assert_text "Coin was successfully updated"
    click_on "Voltar"
  end

  test "destroying a Coin" do
    visit coins_url
    accept_confirm do
      click_on "Apagar", match: :first
    end

    assert_text "Coin was successfully destroyed"
  end
end
