.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CAESound11SetPositionE7CVector:near
public _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
public loc_4efe83
.text segment byte public use32 'CODE'
_ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:
mov ax, word ptr [esp + 4]
mov edx, dword ptr [esp + 0Ch]
sub esp, 0Ch
push ebx
push esi
mov esi, ecx
mov cx, word ptr [esp + 01Ch]
push edi
lea edi, [esi + 8]
mov word ptr [esi + 2], cx
mov ecx, dword ptr [edi]
xor ebx, ebx
cmp ecx, ebx
mov word ptr [esi], ax
mov dword ptr [esi + 4], edx
je short loc_4efe83
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], ebx
loc_4efe83:
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [esi + 014h], eax
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [esi + 018h], ecx
mov dword ptr [esi + 01Ch], edx
mov dword ptr [esi + 020h], eax
mov dword ptr [esp + 0Ch], 0
mov edx, dword ptr [esp + 0Ch]
lea ecx, [esi + 030h]
mov dword ptr [ecx], edx
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 4], eax
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 02Ch]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 4], edx
or edi, 0FFFFFFFFh
mov dword ptr [eax + 8], ecx
mov ecx, esi
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 010h], 0BF800000h
mov dword ptr [esi + 03Ch], ebx
call near ptr _ZN8CAESound11SetPositionE7CVector
mov edx, dword ptr [esp + 040h]
mov al, byte ptr [esp + 044h]
mov cx, word ptr [esp + 048h]
mov dword ptr [esi + 050h], edx
mov dx, word ptr [esp + 050h]
mov word ptr [esi + 070h], di
pop edi
mov word ptr [esi + 05Eh], bx
mov word ptr [esi + 068h], bx
mov dword ptr [esi + 06Ch], ebx
mov byte ptr [esi + 054h], al
mov word ptr [esi + 056h], cx
mov word ptr [esi + 058h], 1
mov word ptr [esi + 05Ch], dx
mov dword ptr [esi + 060h], 0C2C80000h
mov dword ptr [esi + 064h], 03F800000h
pop esi
pop ebx
add esp, 0Ch
ret 038h
db 090h,090h,090h,090h,090h,090h
.text ends
end
