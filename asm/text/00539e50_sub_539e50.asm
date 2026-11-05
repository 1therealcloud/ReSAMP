.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public sub_539e50
public loc_539e57
public loc_539e70
public loc_539e85
public loc_539e8c
public loc_539e96
public loc_539ec1
public loc_539edf
public loc_539eea
public loc_539ef6
public loc_539ef8
public loc_539ef9
.text segment byte public use32 'CODE'
sub_539e50:
push ebx
xor ebx, ebx
xor eax, eax
mov edx, ecx
loc_539e57:
test byte ptr [edx], 3
je short loc_539e8c
inc eax
add edx, 028h
cmp eax, 03Ch
jl short loc_539e57
cmp byte ptr [esp + 8], bl
push esi
je short loc_539e85
xor eax, eax
mov esi, ecx
loc_539e70:
mov dl, byte ptr [esi]
test dl, 2
je short loc_539e96
test dl, 010h
je short loc_539e96
inc eax
add esi, 028h
cmp eax, 03Ch
jl short loc_539e70
loc_539e85:
pop esi
xor eax, eax
pop ebx
ret 4
loc_539e8c:
lea eax, [eax + eax*4]
lea eax, [ecx + eax*8]
pop ebx
ret 4
loc_539e96:
lea edx, [eax + eax*4]
lea esi, [ecx + edx*8]
mov dl, byte ptr [esi]
and dl, 0FDh
mov al, dl
test al, 1
mov byte ptr [esi], dl
je short loc_539ef9
mov ecx, dword ptr [esi + 024h]
and al, 0F6h
or al, 010h
cmp ecx, ebx
mov dword ptr [esi + 018h], ebx
mov byte ptr [esi], al
je short loc_539ec1
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 024h], ebx
loc_539ec1:
mov eax, dword ptr [esi + 010h]
cmp eax, ebx
push edi
lea edi, [esi + 010h]
je short loc_539ef8
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 3
jne short loc_539edf
mov dword ptr [eax + 0730h], ebx
jmp short loc_539eea
loc_539edf:
cmp cl, 2
jne short loc_539eea
mov dword ptr [eax + 0490h], ebx
loc_539eea:
mov ecx, dword ptr [edi]
cmp ecx, ebx
je short loc_539ef6
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_539ef6:
mov dword ptr [edi], ebx
loc_539ef8:
pop edi
loc_539ef9:
mov eax, esi
pop esi
pop ebx
ret 4
.text ends
end
