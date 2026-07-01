import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Botón principal con estado de carga, estilo "activar herramienta".
class LoadingButton extends StatelessWidget {
  final bool isLoading;
  final String label;
  final VoidCallback onPressed;

  const LoadingButton({
    super.key,
    required this.isLoading,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: isLoading ? null : onPressed,
        icon: isLoading
            ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Color(0xFF1A1000),
                ),
              )
            : const Icon(Icons.bolt_rounded),
        label: Text(isLoading ? 'PROCESANDO…' : label.toUpperCase()),
      ),
    );
  }
}

/// Mensaje de error con el estilo de "alerta de taller" (franja de peligro).
class ErrorMessage extends StatelessWidget {
  final String message;
  const ErrorMessage({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.danger.withOpacity(.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.danger.withOpacity(.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber_rounded,
              color: AppColors.danger, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: AppColors.danger, height: 1.3),
            ),
          ),
        ],
      ),
    );
  }
}

/// Etiqueta tipo "código de catálogo de ferretería" (ej. N.02 · GÉNERO).
/// Es el elemento firma del sistema de diseño: cada vista es una
/// "herramienta" numerada, como en una ficha de inventario de taller.
class CatalogTag extends StatelessWidget {
  final String code;
  final Color color;

  const CatalogTag({super.key, required this.code, this.color = AppColors.amber});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(.5)),
      ),
      child: Text(
        code,
        style: AppTheme.tagFont.copyWith(
          fontSize: 12,
          color: color,
        ),
      ),
    );
  }
}

/// Cabecera reutilizable de sección: tag de catálogo + título + subtítulo.
class ToolHeader extends StatelessWidget {
  final String code;
  final String title;
  final String subtitle;
  final Color accent;

  const ToolHeader({
    super.key,
    required this.code,
    required this.title,
    required this.subtitle,
    this.accent = AppColors.amber,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CatalogTag(code: code, color: accent),
        const SizedBox(height: 10),
        Text(title,
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(height: 1.1)),
        const SizedBox(height: 6),
        Text(subtitle,
            style: const TextStyle(color: AppColors.textMuted, height: 1.4)),
      ],
    );
  }
}

/// Contenedor "ficha técnica": tarjeta con esquinas tipo plano/blueprint.
class SpecCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const SpecCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.stroke),
      ),
      child: child,
    );
  }
}
