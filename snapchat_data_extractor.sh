rm -r /storage/emulated/0/snapchat_exports
mkdir -v /storage/emulated/0/snapchat_exports
cp -r /data/data/com.snapchat.android/files/file_manager/chat_snap /storage/emulated/0/snapchat_exports
cp -r /data/data/com.snapchat.android/files/file_manager/story_snap /storage/emulated/0/snapchat_exports
cp /data/data/com.snapchat.android/files/file_manager/snap_first_frame/* /storage/emulated/0/snapchat_exports/story_snap
cp -r /data/data/com.snapchat.android/files/file_manager/snap /storage/emulated/0/snapchat_exports
cp -r /data/data/com.snapchat.android/files/file_manager/posted_story_snap /storage/emulated/0/snapchat_exports
cp -r /data/data/com.snapchat.android/files/file_manager/memories_media /storage/emulated/0/snapchat_exports
cp -r /data/data/com.snapchat.android/files/file_manager/memories_thumbnail /storage/emulated/0/snapchat_exports
#cp -r /data/data/com.snapchat.android/files/file_manager/memories_overlay /storage/emulated/0/snapchat_exports
cp -r /data/data/com.snapchat.android/files/file_manager/media_package_thumb /storage/emulated/0/snapchat_exports
cp -r /data/data/com.snapchat.android/files/file_manager/external_sticker /storage/emulated/0/snapchat_exports
cp -r /data/data/com.snapchat.android/files/file_manager/non_user_bitmoji /storage/emulated/0/snapchat_exports

for folder in /storage/emulated/0/snapchat_exports/*/;
do
	for file in $folder*; 
	do
		if (file "$file" | grep text);
		then mv "$file" "$file.txt";
		else 
			if (head -n 1 "$file" | grep mp4);
			then mv "$file" "$file.mp4";
			else 
				if (head -n 1 "$file" | grep JFIF);
				then mv "$file" "$file.jfif"
				else 
					if (head -n 1 "$file" | grep WEBP);
					then mv "$file" "$file.webp"
					else 
						if (head -n 1 "$file" | grep PNG);
						then mv "$file" "$file.png"
						fi
					fi
				fi
			fi
		fi
	done
	for file in "$folder/*.txt"; do rm "$file"; done
done
