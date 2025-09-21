# 🚀 Rick & Morty iOS App

Una aplicación iOS nativa desarrollada en SwiftUI que consume la [API de Rick and Morty](https://rickandmortyapi.com/) para mostrar información detallada de todos los personajes de la serie.

## 📱 Capturas de Pantalla

<div align="center">
  <img src="img/1.jpg" alt="Pantalla Principal" width="300"/>
  <img src="img/2.jpg" alt="Vista de Personajes" width="300"/>
</div>

## ✨ Características

- **🎨 Interfaz Moderna**: Diseño con efectos glass y animaciones fluidas
- **🔍 Búsqueda Inteligente**: Busca personajes por nombre en tiempo real
- **📱 SwiftUI Nativo**: Interfaz completamente desarrollada con SwiftUI
- **🌐 API Integration**: Consume la API oficial de Rick and Morty
- **♾️ Scroll Infinito**: Carga automática de más personajes al hacer scroll
- **🎭 Vista de Detalle**: Información completa de cada personaje
- **🌙 Tema Oscuro**: Optimizado para modo oscuro
- **🔄 Pull to Refresh**: Actualiza la lista deslizando hacia abajo
- **⚡ Async/Await**: Manejo moderno de operaciones asíncronas

## 🏗️ Arquitectura

La aplicación sigue el patrón **MVVM (Model-View-ViewModel)** con las siguientes capas:

```
RicKAndMortyTest/
├── Models/
│   └── Character.swift          # Modelos de datos
├── Views/
│   ├── IntroView.swift         # Pantalla de introducción
│   ├── CharacterListView.swift # Lista de personajes
│   └── CharacterDetailView.swift # Detalle del personaje
├── ViewModels/
│   └── CharacterViewModel.swift # Lógica de negocio
├── Services/
│   └── RickAndMortyAPI.swift   # Cliente API
├── Components/
│   └── GlassEffectView.swift   # Componentes reutilizables
└── Utils/
    └── ...                     # Utilidades
```

## 🛠️ Tecnologías Utilizadas

- **SwiftUI**: Framework de interfaz de usuario
- **Combine**: Programación reactiva
- **URLSession**: Cliente HTTP nativo
- **AsyncImage**: Carga asíncrona de imágenes
- **NavigationStack**: Navegación moderna de iOS 16+

## 📋 Funcionalidades

### 🎬 Pantalla de Introducción
- Animaciones espirales con efectos visuales
- Logo animado con transiciones suaves
- Indicador de carga personalizado

### 📜 Lista de Personajes
- Tarjetas con diseño glass effect
- Información básica: nombre, estado, especie, ubicación
- Indicadores visuales de estado (vivo/muerto/desconocido)
- Búsqueda en tiempo real
- Carga paginada automática

### 🔍 Detalle del Personaje
- Información completa del personaje
- Imagen de alta resolución
- Datos de origen y ubicación actual
- Lista de episodios donde aparece

## 🚀 Instalación y Configuración

### Requisitos
- Xcode 14.0+
- iOS 16.0+
- Swift 5.7+

### Pasos de Instalación

1. **Clona el repositorio**
   ```bash
   git clone https://github.com/tuusuario/RicKAndMortyTest.git
   cd RicKAndMortyTest
   ```

2. **Abre el proyecto en Xcode**
   ```bash
   open RicKAndMortyTest.xcodeproj
   ```

3. **Selecciona tu dispositivo o simulador**
   - iPhone 14 Pro o superior recomendado para mejor experiencia

4. **Ejecuta la aplicación**
   - Presiona `Cmd + R` o click en el botón Play

## 🌐 API Integration

La aplicación consume la [Rick and Morty API](https://rickandmortyapi.com/) que proporciona:

- **GET /character**: Lista paginada de personajes
- **GET /character/{id}**: Detalles de un personaje específico
- **Parámetros de búsqueda**: Filtrado por nombre, estado, especie, etc.

### Ejemplo de Respuesta API
```json
{
  "info": {
    "count": 826,
    "pages": 42,
    "next": "https://rickandmortyapi.com/api/character/?page=2",
    "prev": null
  },
  "results": [
    {
      "id": 1,
      "name": "Rick Sanchez",
      "status": "Alive",
      "species": "Human",
      "type": "",
      "gender": "Male",
      "origin": {
        "name": "Earth (C-137)",
        "url": "https://rickandmortyapi.com/api/location/1"
      },
      "location": {
        "name": "Citadel of Ricks",
        "url": "https://rickandmortyapi.com/api/location/3"
      },
      "image": "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
      "episode": [...],
      "url": "https://rickandmortyapi.com/api/character/1",
      "created": "2017-11-04T18:48:46.250Z"
    }
  ]
}
```

## 🎨 Diseño y UX

### Principios de Diseño
- **Glass Morphism**: Efectos de cristal translúcido
- **Modo Oscuro**: Optimizado para visualización nocturna
- **Animaciones Fluidas**: Transiciones suaves entre vistas
- **Responsive**: Adaptable a diferentes tamaños de pantalla

### Paleta de Colores
- **Primario**: Tonos verdes y azules (tema Rick and Morty)
- **Secundario**: Grises translúcidos para efectos glass
- **Acentos**: Colores de estado (verde=vivo, rojo=muerto, gris=desconocido)

## 🧪 Características Técnicas

### Manejo de Estados
- `@StateObject` para ViewModels
- `@Published` para propiedades observables
- `@State` para estados locales de vistas

### Networking
- Async/Await para operaciones asíncronas
- Manejo de errores personalizado
- Retry automático en fallos de red

### Performance
- `LazyVStack` para renderizado eficiente
- Carga paginada para optimizar memoria
- Cache automático de imágenes con AsyncImage

## 🤝 Contribuciones

¡Las contribuciones son bienvenidas! Si tienes ideas para mejorar la aplicación:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📝 Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo `LICENSE` para más detalles.

## 👨‍💻 Autor

**Jose A Ramirez Z**
- GitHub: [@tuusuario](https://github.com/tuusuario)
- Email: tu.email@ejemplo.com

## 🙏 Agradecimientos

- [Rick and Morty API](https://rickandmortyapi.com/) por proporcionar la API gratuita
- Comunidad de SwiftUI por los recursos y tutoriales
- Adult Swim y Dan Harmon por crear Rick and Morty

---

⭐ **¡Si te gusta el proyecto, dale una estrella!** ⭐

*Wubba Lubba Dub Dub!* 🥒👨‍🔬
