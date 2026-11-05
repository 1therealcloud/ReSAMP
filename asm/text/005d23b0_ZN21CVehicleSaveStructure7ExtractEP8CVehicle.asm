.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable9SetMatrixERK7CMatrix:near
public _ZN21CVehicleSaveStructure7ExtractEP8CVehicle
.text segment byte public use32 'CODE'
_ZN21CVehicleSaveStructure7ExtractEP8CVehicle:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
push esi
mov ecx, edi
call near ptr _ZN10CPlaceable9SetMatrixERK7CMatrix
mov al, byte ptr [esi + 049h]
mov byte ptr [edi + 0434h], al
mov cl, byte ptr [esi + 04Ah]
mov byte ptr [edi + 0435h], cl
mov dl, byte ptr [esi + 04Bh]
mov byte ptr [edi + 0436h], dl
mov al, byte ptr [esi + 04Ch]
mov byte ptr [edi + 0437h], al
mov cx, word ptr [esi + 04Eh]
mov word ptr [edi + 045Ch], cx
mov dl, byte ptr [esi + 050h]
mov byte ptr [edi + 0488h], dl
mov eax, dword ptr [esi + 054h]
mov dword ptr [edi + 0494h], eax
mov ecx, dword ptr [esi + 058h]
mov dword ptr [edi + 049Ch], ecx
mov edx, dword ptr [esi + 05Ch]
mov dword ptr [edi + 04A0h], edx
mov eax, dword ptr [esi + 060h]
mov dword ptr [edi + 0428h], eax
mov ecx, dword ptr [esi + 064h]
mov dword ptr [edi + 042Ch], ecx
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
