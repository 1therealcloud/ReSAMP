.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FrontEndMenuManager:byte
extern _MessageLoop:near
extern _Z19DoRWStuffEndOfFrameb:near
extern _Z21DoRWStuffStartOfFramesssssss:near
extern _ZN12CMenuManager13MessageScreenEPcbb:near
extern _ZN12CMenuManager29DoSettingsBeforeStartingAGameEv:near
extern _ZN4CPad10UpdatePadsEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN5CGame16bMissionPackGameE:byte
extern _ZN6CTimer12EndUserPauseEv:near
extern _ZN6CTimer14StartUserPauseEv:near
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aMpackMpackDScr:byte
extern aMpackMpackDTex:byte
extern aNo_pak:byte
extern gString:byte
extern gta_empty_string:byte
extern mode:byte
extern sprintf:near
extern unk_b7315c:byte
extern unk_b7317a:byte
extern unk_b733cc:byte
extern unk_b733ea:byte
public _ZN12CMenuManager25CheckMissionPackValidMenuEv
public loc_57d7a4
public loc_57d7a7
public loc_57d7b4
public loc_57d7c0
public loc_57d813
public loc_57d827
public loc_57d83f
.text segment byte public use32 'CODE'
_ZN12CMenuManager25CheckMissionPackValidMenuEv:
push ebp
push esi
push edi
mov ebp, ecx
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
movzx eax, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
push eax
push offset aMpackMpackDScr
push offset gString
call near ptr sprintf
push offset mode
push offset gString
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
movzx ecx, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
push ecx
push offset aMpackMpackDTex
push offset gString
mov esi, eax
call near ptr sprintf
push offset mode
push offset gString
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
push offset gta_empty_string
mov edi, eax
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 02Ch
test esi, esi
jle short loc_57d7a7
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
test edi, edi
jle short loc_57d7a4
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 8
pop edi
pop esi
mov al, 1
pop ebp
ret
loc_57d7a4:
add esp, 4
loc_57d7a7:
test edi, edi
jle short loc_57d7b4
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
loc_57d7b4:
call near ptr _ZN6CTimer14StartUserPauseEv
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_57d7c0:
call near ptr _MessageLoop
call near ptr _ZN4CPad10UpdatePadsEv
push 0
push 1
push offset aNo_pak
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager13MessageScreenEPcbb
push 0
push 0
push 0
push 0
push 0
push 0
push 0
call near ptr _Z21DoRWStuffStartOfFramesssssss
call near ptr _Z19DoRWStuffEndOfFrameb
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 020h
cmp word ptr ds:[unk_b733cc], 0
je short loc_57d813
cmp word ptr ds:[unk_b7315c], 0
je short loc_57d83f
loc_57d813:
cmp word ptr ds:[unk_b733ea], 0
je short loc_57d827
cmp word ptr ds:[unk_b7317a], 0
je short loc_57d83f
loc_57d827:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 020h], 0
je short loc_57d7c0
cmp word ptr [eax + 050h], 0
jne short loc_57d7c0
loc_57d83f:
call near ptr _ZN6CTimer12EndUserPauseEv
mov ecx, offset FrontEndMenuManager
mov byte ptr ds:[_ZN5CGame16bMissionPackGameE], 0
call near ptr _ZN12CMenuManager29DoSettingsBeforeStartingAGameEv
pop edi
pop esi
mov byte ptr [ebp + 033h], 0
xor al, al
pop ebp
ret
db 090h
.text ends
end
