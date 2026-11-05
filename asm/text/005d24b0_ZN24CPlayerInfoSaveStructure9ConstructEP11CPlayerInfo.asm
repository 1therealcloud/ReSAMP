.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CPlayerInfoSaveStructure9ConstructEP11CPlayerInfo
.text segment byte public use32 'CODE'
_ZN24CPlayerInfoSaveStructure9ConstructEP11CPlayerInfo:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 0B8h]
mov dword ptr [ecx], edx
mov dx, word ptr [eax + 0130h]
mov word ptr [ecx + 4], dx
mov dl, byte ptr [eax + 0DCh]
mov byte ptr [ecx + 6], dl
mov edx, dword ptr [eax + 0134h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax + 0BCh]
mov dword ptr [ecx + 0Ch], edx
mov dl, byte ptr [eax + 0144h]
mov byte ptr [ecx + 010h], dl
mov edx, dword ptr [eax + 0C0h]
mov dword ptr [ecx + 014h], edx
mov edx, dword ptr [eax + 0C4h]
mov dword ptr [ecx + 018h], edx
mov dl, byte ptr [eax + 014Ch]
mov byte ptr [ecx + 01Ch], dl
mov dl, byte ptr [eax + 014Dh]
mov byte ptr [ecx + 01Dh], dl
mov dl, byte ptr [eax + 014Eh]
mov byte ptr [ecx + 01Eh], dl
mov dl, byte ptr [eax + 014Fh]
mov byte ptr [ecx + 01Fh], dl
mov dl, byte ptr [eax + 0150h]
mov byte ptr [ecx + 020h], dl
mov dl, byte ptr [eax + 0151h]
mov byte ptr [ecx + 021h], dl
mov dl, byte ptr [eax + 0152h]
mov byte ptr [ecx + 022h], dl
mov dl, byte ptr [eax + 0153h]
mov byte ptr [ecx + 023h], dl
mov dl, byte ptr [eax + 0154h]
mov byte ptr [ecx + 024h], dl
mov ax, word ptr [eax + 0156h]
mov word ptr [ecx + 026h], ax
ret 4
db 090h,090h,090h,090h
.text ends
end
