<!-- ce fichier contient le JS (partie script), le HTML, et le CSS (partie
style) pour ton site de recettes-->
<script>
// on importe les icônes
  import Icon from "@iconify/svelte";
  import { onMount } from "svelte"



  let recipes=$state([]);
  async function getRecipes (){
    const response  = await fetch ('http://localhost:3000/recipes')
    recipes = await response.json();
  };

  onMount(async() => {
  await getRecipes();
  });

  // Variables d'état pour le formulaire
  let newTitle = $state("");
  let newImgSrc = $state("");
  let newDescription = $state("");
  let newRecipe = {};

  // Fonction de gestion de soumission du formulaire
  async function handleSubmit (event) {
    event.preventDefault();

    const lastIndex = recipes.length - 1;
    console.log("lastindex:", lastIndex);

    const idMax = recipes[lastIndex].id;
    console.log("idMax:", idMax);

    const nextId = parseInt(idMax + 1).toString();
    newRecipe = {
      id: nextId,
      title: newTitle,
      image: newImgSrc,
      steps: newDescription,
    };

    recipes.push({newRecipe});

    const reponse = await fetch (`http://localhost:3000/recipes`,
    {
      method : "POST",
      headers : {"content-type":'application/json'
    },
    body: JSON.stringify (newRecipe)
  });

    newTitle = "";
    newImgSrc = "";
    newDescription = "";
  };

  // Fonction pour supprimer une recette par son ID

    async function deleteRecipe (id){
      const response = await fetch (`http://localhost:3000/recipes/${id}`, {
        method : "DELETE",
      })
      recipes = recipes.filter((recipe) => recipe.id !== id);
    }



</script>

<div class="container">
  <header>
    <a href="/">
      <img src="logo.png" alt="Logo" aria-hidden="true" />
    </a>
  </header>

  <section class="submission-form">
    <h1>Ajouter une recette</h1>
    <form onsubmit={handleSubmit}>
      <div class="form__section">
        <label for="titre">Titre</label>
        <input
          id="titre"
          type="text"
          placeholder="Titre de votre annonce"
          bind:value={newTitle}
          required
        />
      </div>
      <div class="form__section">
        <label for="imgSrc">Image Url</label>
        <input
          id="imgSrc"
          type="text"
          placeholder="Lien de votre image"
          bind:value={newImgSrc}
          required
        />
      </div>
      <div class="form__section">
        <label for="description">Description</label>
        <textarea
          id="description"
          placeholder="Merci de rajouter des étapes à votre recette."
          bind:value={newDescription}
          required
        ></textarea>
      </div>
      <button class="btn" type="submit"> Ajouter </button>
    </form>
  </section>

  <section id="recipes">
    {#each recipes as recipe, index}
      <article>
          <button class="del-button" aria-label="Supprimer" onclick={() => deleteRecipe(recipe.id)}><Icon icon="typcn:times-outline" width="20" height="20" /></button>
        <div>
          <img src="{recipe.image}" alt={recipe.title} />
        </div>
        <h2>{recipe.title}</h2>
        <p class="steps">
          {recipe.description}
        </p>

        
          <div class="btn-icon">
            <Icon icon="typcn:times-outline" width="20" height="20" />
          </div>
      </article>
    {/each}
  </section>
</div>

<style>
  :global(body) {
    margin: 0;
    font-family: "Roboto", Arial, sans-serif;
    background-color: #ffffff;
  }

  #recipes {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  }

  article {
    border-radius: 5px;
    margin: 1rem;
    padding: 1rem;
    position: relative;
    box-shadow: 0 0 5px rgba(0, 0, 0, 0.1);
  }

  #recipes img {
    border-radius: 5px;
    max-width: 100%;
    max-height: 100px;
    width: 100%;
    object-fit: cover;
  }

  form {
    margin-bottom: 1rem;
  }

  label {
    display: block;
    margin-bottom: 0.5rem;
  }

  input,
  textarea {
    width: 100%;
    padding: 0.5rem;
    border-radius: 5px;
    border: 1px solid #ccc;
    margin-bottom: 0.5rem;
    box-sizing: border-box;
  }

  button {
    padding: 0.5rem 1rem;
    background-color: #c56e33;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    margin-top: 1rem;
  }

  button:hover {
    color: #c56e33;
    background-color: lightgrey;
  }
  .del-button{
  width: 35px;
  height: 35px;
  display: flex;
  flex-direction: column;
  border-radius: 50%;
  justify-content: center;
  align-items: center;
  position: absolute;
  top: -10px;
  right: -10px;
  }

  textarea {
    min-height: 100px;
  }
</style>