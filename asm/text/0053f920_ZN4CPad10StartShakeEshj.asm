.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_ba6768:byte
public _ZN4CPad10StartShakeEshj
public loc_53f94b
public loc_53f962
public loc_53f97d
public loc_53f995
public loc_53f996
.text segment byte public use32 'CODE'
_ZN4CPad10StartShakeEshj:
mov al, byte ptr ds:[unk_ba6768]
xor edx, edx
db 03Ah,0C2h ; cmp al, dl
je short loc_53f996
cmp byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE], dl
jne short loc_53f996
mov al, byte ptr [esp + 8]
db 03Ah,0C2h ; cmp al, dl
jne short loc_53f94b
mov word ptr [ecx + 010Ch], dx
mov byte ptr [ecx + 0110h], dl
ret 0Ch
loc_53f94b:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push esi
cmp edx, dword ptr [ecx + 012Ch]
jae short loc_53f962
cmp al, byte ptr [ecx + 0130h]
jbe short loc_53f995
loc_53f962:
mov dx, word ptr [esp + 8]
cmp dx, word ptr [ecx + 010Ch]
jle short loc_53f97d
mov word ptr [ecx + 010Ch], dx
mov byte ptr [ecx + 0110h], al
loc_53f97d:
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edx, dword ptr [esp + 010h]
add esi, edx
mov dword ptr [ecx + 012Ch], esi
mov byte ptr [ecx + 0130h], al
loc_53f995:
pop esi
loc_53f996:
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
