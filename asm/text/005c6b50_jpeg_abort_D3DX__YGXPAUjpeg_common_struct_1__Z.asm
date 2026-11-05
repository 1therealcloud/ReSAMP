.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_abort@D3DX@@YGXPAUjpeg_common_struct@1@@Z
public loc_5c6b7f
public loc_5c6b86
.text segment byte public use32 'CODE'
?jpeg_abort@D3DX@@YGXPAUjpeg_common_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_5c6b86
push 1
push esi
call dword ptr [eax + 024h]
mov al, byte ptr [esi + 010h]
add esp, 8
test al, al
je short loc_5c6b7f
mov dword ptr [esi + 014h], 0C8h
mov dword ptr [esi + 010Ch], 0
pop esi
ret
loc_5c6b7f:
mov dword ptr [esi + 014h], 064h
loc_5c6b86:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
