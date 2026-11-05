.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN13CQuadTreeNode7AddItemEPvRK5CRect:near
extern _ZN9CColAccel14isCacheLoadingEv:near
extern _ZN9CColAccel9getIplDefEi:near
extern _ZN9CIplStore12ms_pQuadTreeE:byte
extern _ZN9CIplStore8ms_pPoolE:byte
public _ZN9CIplStore20LoadAllRemainingIplsEv
public loc_4057a0
public loc_4057ce
public loc_405807
public loc_405825
.text segment byte public use32 'CODE'
_ZN9CIplStore20LoadAllRemainingIplsEv:
sub esp, 038h
push ebx
push ebp
push esi
push edi
mov edi, 034h
mov ebx, 1
mov dword ptr [esp + 010h], edi
jmp short loc_4057a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_4057a0:
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov ecx, dword ptr [eax + 4]
cmp byte ptr [ebx + ecx*1], 0
js short loc_405825
mov ebp, dword ptr [eax]
add ebp, edi
je short loc_405825
fld dword ptr [ebp]
fcomp dword ptr [ebp + 8]
fnstsw ax
test ah, 041h
je short loc_4057ce
fld dword ptr [ebp + 0Ch]
fcomp dword ptr [ebp + 4]
fnstsw ax
test ah, 041h
jne short loc_405825
loc_4057ce:
call near ptr _ZN9CColAccel14isCacheLoadingEv
test al, al
je short loc_405807
lea edx, [esp + 014h]
push ebx
push edx
call near ptr _ZN9CColAccel9getIplDefEi
add esp, 8
mov esi, eax
mov ecx, 0Dh
mov edi, ebp
rep movsd
push ebp
mov byte ptr [ebp + 02Dh], 0
mov ecx, dword ptr ds:[_ZN9CIplStore12ms_pQuadTreeE]
push ebp
call near ptr _ZN13CQuadTreeNode7AddItemEPvRK5CRect
mov edi, dword ptr [esp + 010h]
jmp short loc_405825
loc_405807:
lea esi, [ebx + 062A7h]
push 018h
push esi
call near ptr _ZN10CStreaming12RequestModelEii
push 1
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 010h
loc_405825:
add edi, 034h
inc ebx
cmp edi, 03400h
mov dword ptr [esp + 010h], edi
jl near ptr loc_4057a0
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
