# Blueprint: Olivos Verdes App

## Descripción General

"Olivos Verdes" es una aplicación móvil desarrollada en Flutter. La aplicación está diseñada para ser visualmente atractiva, con una paleta de colores personalizada y tipografía moderna. Sigue las mejores prácticas de desarrollo de Flutter, incluyendo una arquitectura limpia, manejo de estado eficiente y un diseño responsivo.

## Características y Diseño

### Versión Inicial

*   **Navegación Básica:** La aplicación utiliza rutas nombradas de Flutter (`Navigator 1.0`) para la navegación entre la pantalla de presentación, la pantalla de inicio y la pantalla de creación de cuenta.
*   **Tema Personalizado (Material 2):**
    *   Se definió una paleta de colores simple con un verde claro, un rosa claro y un verde oscuro para el texto.
    *   El tema se configuró utilizando `ThemeData` con `ColorScheme.fromSwatch()`, un enfoque de Material 2.
    *   Se definió un `TextTheme` básico con tamaños de fuente y colores específicos.
*   **Estructura de Archivos:** El código está organizado con las diferentes pantallas en un directorio `lib/mis_pantallas`.

## Plan Actual: Refactorización a Material 3 y Temas

El objetivo de esta actualización es modernizar la aplicación para que siga las guías de diseño de Material 3 (M3) y para añadir soporte para temas claro y oscuro, mejorando la experiencia del usuario y la calidad del código.

### Pasos Detallados

1.  **Añadir Dependencias:**
    *   Se añadirá `provider` a `pubspec.yaml` para gestionar el estado del tema (claro/oscuro) de forma eficiente.
    *   Se añadirá `google_fonts` para mejorar la estética de la tipografía y facilitar su gestión.

2.  **Refactorizar `lib/main.dart`:**
    *   **Implementar `ThemeProvider`:** Se creará una clase `ThemeProvider` que utilice `ChangeNotifier` para notificar a la aplicación sobre los cambios de tema.
    *   **Integrar `Provider`:** La aplicación se envolverá en un `ChangeNotifierProvider` para que el `ThemeProvider` esté disponible en todo el árbol de widgets.
    *   **Actualizar a Material 3:**
        *   Se configurará `useMaterial3: true` en `ThemeData`.
        *   Se reemplazará `ColorScheme.fromSwatch()` por `ColorScheme.fromSeed`, utilizando el `verdeTexto` actual como color semilla (`seedColor`) para generar una paleta de colores M3 armónica y completa.
    *   **Crear Temas Claro y Oscuro:** Se definirán dos `ThemeData` separados: `lightTheme` y `darkTheme`, ambos basados en el mismo `seedColor` pero con `brightness` diferente.
    *   **Integrar `google_fonts`:** El `TextTheme` se actualizará para usar fuentes de Google Fonts (por ejemplo, `Oswald` y `Roboto`), proporcionando un aspecto más profesional.
    *   **Actualizar `MaterialApp`:** Se configurará `MaterialApp` para que consuma el `ThemeProvider`, utilizando las propiedades `theme`, `darkTheme` y `themeMode`.

3.  **Añadir Selector de Tema:**
    *   Se modificará `lib/mis_pantallas/pantalla_inicio.dart` para añadir un `IconButton` en la `AppBar`.
    *   Este botón permitirá al usuario cambiar entre el tema claro y el oscuro, llamando a un método en `ThemeProvider`.

4.  **Verificación y Formateo:**
    *   Se ejecutarán los comandos `flutter pub get` y `dart format .` para asegurar que las dependencias estén actualizadas y el código esté bien formateado.
    *   Se revisará la aplicación en busca de errores de análisis o de tiempo de ejecución después de los cambios.
