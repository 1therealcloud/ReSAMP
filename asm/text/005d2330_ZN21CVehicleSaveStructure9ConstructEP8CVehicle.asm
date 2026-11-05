.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixaSERKS_:near
public _ZN21CVehicleSaveStructure9ConstructEP8CVehicle
.text segment byte public use32 'CODE'
_ZN21CVehicleSaveStructure9ConstructEP8CVehicle:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 014h]
push eax
mov esi, ecx
call near ptr _ZN7CMatrixaSERKS_
mov cl, byte ptr [edi + 0434h]
mov byte ptr [esi + 049h], cl
mov dl, byte ptr [edi + 0435h]
mov byte ptr [esi + 04Ah], dl
mov al, byte ptr [edi + 0436h]
mov byte ptr [esi + 04Bh], al
mov cl, byte ptr [edi + 0437h]
mov byte ptr [esi + 04Ch], cl
mov dx, word ptr [edi + 045Ch]
mov word ptr [esi + 04Eh], dx
mov al, byte ptr [edi + 0488h]
mov byte ptr [esi + 050h], al
mov ecx, dword ptr [edi + 0494h]
mov dword ptr [esi + 054h], ecx
mov edx, dword ptr [edi + 049Ch]
mov dword ptr [esi + 058h], edx
mov eax, dword ptr [edi + 04A0h]
mov dword ptr [esi + 05Ch], eax
mov ecx, dword ptr [edi + 0428h]
mov dword ptr [esi + 060h], ecx
mov edx, dword ptr [edi + 042Ch]
pop edi
mov dword ptr [esi + 064h], edx
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
