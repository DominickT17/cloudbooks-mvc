-- Consultas de solo lectura: ejecutar contra la base académica recién creada.
SELECT (SELECT COUNT(*) FROM dbo.Libros) AS Libros,
       (SELECT COUNT(*) FROM dbo.AspNetUsers) AS Usuarios,
       (SELECT COUNT(*) FROM dbo.AspNetRoles) AS Roles,
       (SELECT COUNT(*) FROM dbo.Categorias) AS Categorias,
       (SELECT COUNT(*) FROM dbo.Autores) AS Autores,
       (SELECT COUNT(*) FROM dbo.Editoriales) AS Editoriales,
       (SELECT COUNT(*) FROM dbo.__EFMigrationsHistory) AS Migraciones;
SELECT Formato, COUNT(*) AS Cantidad FROM dbo.Libros GROUP BY Formato;
SELECT u.Email, r.Name AS Rol FROM dbo.AspNetUsers u
JOIN dbo.AspNetUserRoles ur ON ur.UserId = u.Id
JOIN dbo.AspNetRoles r ON r.Id = ur.RoleId ORDER BY u.Email;
SELECT ISBN, COUNT(*) AS Repeticiones FROM dbo.Libros GROUP BY ISBN HAVING COUNT(*) > 1;
SELECT l.Id, l.Titulo FROM dbo.Libros l
LEFT JOIN dbo.Categorias c ON c.Id = l.CategoriaId
LEFT JOIN dbo.Editoriales e ON e.Id = l.EditorialId
WHERE c.Id IS NULL OR e.Id IS NULL OR NOT EXISTS
    (SELECT 1 FROM dbo.AutorLibro al WHERE al.LibrosId = l.Id);
SELECT name, is_disabled, is_not_trusted FROM sys.foreign_keys WHERE is_disabled = 1 OR is_not_trusted = 1;
SELECT name, is_disabled, is_not_trusted FROM sys.check_constraints WHERE is_disabled = 1 OR is_not_trusted = 1;
DBCC CHECKCONSTRAINTS WITH ALL_CONSTRAINTS;
