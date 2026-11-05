.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV13CAEDataStream:byte
extern _ZdlPv:near
extern __imp__CloseHandle@4:byte
public _ZN13CAEDataStreamD2Ev
public loc_4dc4ae
public loc_4dc4c5
.text segment byte public use32 'CODE'
_ZN13CAEDataStreamD2Ev:
push esi
mov esi, ecx
mov al, byte ptr [esi + 0Ch]
test al, al
mov dword ptr [esi], offset _ZTV13CAEDataStream
je short loc_4dc4ae
mov eax, dword ptr [esi + 4]
push eax
mov byte ptr [esi + 0Ch], 0
call dword ptr ds:[__imp__CloseHandle@4]
loc_4dc4ae:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_4dc4c5
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 8], 0
loc_4dc4c5:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
