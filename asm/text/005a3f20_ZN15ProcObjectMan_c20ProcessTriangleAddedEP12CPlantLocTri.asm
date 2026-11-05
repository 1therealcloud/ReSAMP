.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17ProcSurfaceInfo_c10AddObjectsEP12CPlantLocTri:near
public _ZN15ProcObjectMan_c20ProcessTriangleAddedEP12CPlantLocTri
public loc_5a3f40
public loc_5a3f53
public loc_5a3f64
.text segment byte public use32 'CODE'
_ZN15ProcObjectMan_c20ProcessTriangleAddedEP12CPlantLocTri:
push ecx
push ebp
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 4]
xor eax, eax
xor ebp, ebp
test ecx, ecx
mov dword ptr [esp + 8], eax
jle short loc_5a3f64
push ebx
mov ebx, dword ptr [esp + 014h]
push esi
lea esi, [edi + 8]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5a3f40:
mov al, byte ptr [esi]
cmp al, byte ptr [ebx + 046h]
jne short loc_5a3f53
push ebx
mov ecx, esi
call near ptr _ZN17ProcSurfaceInfo_c10AddObjectsEP12CPlantLocTri
add dword ptr [esp + 010h], eax
loc_5a3f53:
mov eax, dword ptr [edi + 4]
inc ebp
add esi, 048h
cmp ebp, eax
jl short loc_5a3f40
mov al, byte ptr [esp + 010h]
pop esi
pop ebx
loc_5a3f64:
pop edi
pop ebp
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
