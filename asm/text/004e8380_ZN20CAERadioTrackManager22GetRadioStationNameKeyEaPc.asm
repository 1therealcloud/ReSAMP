.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aFea_mp3:byte
extern aFea_non:byte
extern aFea_rD:byte
extern sprintf:near
extern unk_85f3ac:byte
extern unk_85f3b4:byte
public _ZN20CAERadioTrackManager22GetRadioStationNameKeyEaPc
public loc_4e83a0
public loc_4e83bc
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager22GetRadioStationNameKeyEaPc:
mov al, byte ptr [esp + 4]
cmp al, 0Dh
jne short loc_4e83a0
mov ecx, dword ptr ds:[aFea_non]
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_85f3b4]
mov dword ptr [eax + 4], edx
ret 8
loc_4e83a0:
cmp al, 0Ch
jne short loc_4e83bc
mov ecx, dword ptr ds:[aFea_mp3]
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_85f3ac]
mov dword ptr [eax + 4], edx
ret 8
loc_4e83bc:
mov ecx, dword ptr [esp + 8]
movsx eax, al
dec eax
push eax
push offset aFea_rD
push ecx
call near ptr sprintf
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
