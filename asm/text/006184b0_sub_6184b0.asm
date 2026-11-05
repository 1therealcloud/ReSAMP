.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern sub_616cd0:near
extern sub_616e30:near
extern sub_6178b0:near
public sub_6184b0
public loc_618501
public loc_618518
.text segment byte public use32 'CODE'
sub_6184b0:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax + 018h]
push edi
push eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
movsx ecx, word ptr [esi + 02Ch]
mov edi, eax
push ecx
push edi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
mov ebx, eax
push edi
shl ebx, 6
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
mov edx, dword ptr [esi + 0Ch]
add eax, ebx
add esp, 010h
mov dword ptr [esi + 014h], eax
push eax
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + edx*4 - 4]
call near ptr sub_616cd0
mov ecx, esi
call near ptr sub_6178b0
mov eax, dword ptr [esi + 0Ch]
xor edi, edi
test eax, eax
jle short loc_618518
loc_618501:
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 010h]
push ecx
mov ecx, dword ptr [edx + edi*4]
call near ptr sub_616e30
mov eax, dword ptr [esi + 0Ch]
inc edi
cmp edi, eax
jl short loc_618501
loc_618518:
pop edi
pop esi
pop ebx
ret 4
db 090h,090h
.text ends
end
