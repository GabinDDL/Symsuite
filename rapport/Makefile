all:
	# -shell escape : nécessaire pour minted
	pdflatex -shell-escape rapport-dudillieu-lin.tex
	# on compile une deuxième fois pour les références
	pdflatex -shell-escape rapport-dudillieu-lin.tex

clean:
	rm -rf *bak *~ *out *log *aux _minted-report *.aex rapport-dudillieu-lin.pdf _minted-rapport-dudillieu-lin
