source ~/CONDA_INIT.sh
EQUIFORMER_ENV=${1:-"./.conda_envs/equiformer"}
if [ ! -d "$EQUIFORMER_ENV" ]
then
	conda env create -f ./conda/env.yaml --prefix $EQUIFORMER_ENV
	conda config --set env_prompt '({name})'
	conda info --envs
    # conda init # -> This will add auto conda init script to ~/.bashrc
	conda activate $EQUIFORMER_ENV
else
	echo "$EQUIFORMER_ENV already exists"
fi
