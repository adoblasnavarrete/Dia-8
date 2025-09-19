-- Ver todos los usuarios
SELECT * FROM Usuarios;

-- Ver todos los videos
SELECT * FROM Videos;

-- Ver todos los comentarios
SELECT * FROM Comentarios;

-- Ver todos los likes
SELECT * FROM Likes;

-- Ver las relaciones de seguimiento entre usuarios
SELECT 
    u1.nombre_usuario AS seguidor,
    u2.nombre_usuario AS seguido,
    s.fecha_seguimiento
FROM Seguidores s
JOIN Usuarios u1 ON s.id_usuario_seguidor = u1.id_usuario
JOIN Usuarios u2 ON s.id_usuario_seguido = u2.id_usuario;

-- Ver videos publicados por un usuario
Select titulo, fecha_publicacion
From videos
Where id_usuario = 1;

SELECT texto, fecha_comentario
FROM Comentarios
WHERE id_video = 1;

SELECT nombre_usuario, pais
FROM Usuarios
ORDER BY nombre_usuario ASC;
