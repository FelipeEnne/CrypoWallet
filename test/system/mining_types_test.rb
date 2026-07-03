require "application_system_test_case"

class MiningTypesTest < ApplicationSystemTestCase
  setup do
    @mining_type = mining_types(:one)
  end

  test "visiting the index" do
    visit mining_types_url
    assert_selector "h1", text: "Tipos de Mineração"
  end

  test "creating a Mining type" do
    visit mining_types_url
    click_on "Novo Tipo de Mineração"

    fill_in "Sigla", with: @mining_type.acronym
    fill_in "Descrição", with: @mining_type.description
    click_on "Criar Tipo de Mineração"

    assert_text "Mining type was successfully created"
    click_on "Voltar"
  end

  test "updating a Mining type" do
    visit mining_types_url
    click_on "Editar", match: :first

    fill_in "Sigla", with: @mining_type.acronym
    fill_in "Descrição", with: @mining_type.description
    click_on "Atualizar Tipo de Mineração"

    assert_text "Mining type was successfully updated"
    click_on "Voltar"
  end

  test "destroying a Mining type" do
    visit mining_types_url
    accept_confirm do
      click_on "Apagar", match: :first
    end

    assert_text "Mining type was successfully destroyed"
  end
end
