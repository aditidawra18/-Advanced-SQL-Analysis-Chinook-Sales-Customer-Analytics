CREATE DATABASE Chinook;
use Chinook;
select * from Artist;
select * from Employee;
select * from Genre;
select * from MediaType;
select * from Playlist;
select * from Album;
select * from Track;
select * from Customer;
select * from Invoice;
select * from InvoiceLine;
select * from PlaylistTrack;



-- Add foreign keys in order to join the tables


--Album table(Connects Album to Artist using ArtistId.)
ALTER TABLE Album 
ADD FOREIGN KEY (ArtistId) REFERENCES Artist(ArtistId);

-- Invoice Table (Connects an Invoice to its Customer.)
ALTER TABLE Invoice
ADD FOREIGN KEY (CustomerId) REFERENCES Customer(CustomerId);

-- Track Table(Connects Track to Album, MediaType, and Genre.)
ALTER TABLE Track
ADD FOREIGN KEY (AlbumId) REFERENCES Album(AlbumId);

ALTER TABLE Track
ADD FOREIGN KEY (GenreId) REFERENCES Genre(GenreId);

ALTER TABLE Track
ADD FOREIGN KEY (MediaTypeId) REFERENCES MediaType(MediaTypeId);

--Invoice Line table(Connects an InvoiceLine to its Invoice and the specific Track being sold.)
ALTER TABLE InvoiceLine
ADD FOREIGN KEY (InvoiceId) REFERENCES Invoice(InvoiceId);

ALTER TABLE InvoiceLine
ADD FOREIGN KEY (TrackId) REFERENCES Track(TrackId);

--Employee Table(Self Referencing,Connects an Employee to their manager within the same table.)
ALTER TABLE employee
ADD FOREIGN KEY (ReportsTo) REFERENCES Employee(EmployeeId);

--Customer Table(Connects a Customer to their support representative.)
ALTER TABLE Customer
ADD FOREIGN KEY (SupportRepId) REFERENCES Employee(EmployeeId);

--PlaylistTrack Table(Connects a Playlist and a Track in a many-to-many relationship.)
ALTER TABLE PlaylistTrack
ADD FOREIGN KEY (PlaylistId) REFERENCES Playlist(PlaylistId);

ALTER TABLE PlaylistTrack 
ADD FOREIGN KEY (TrackId) REFERENCES Track(TrackId);














































































































































































































































































































PlaylistTrack;