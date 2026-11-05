.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN4CPed3SayEtjfhhh:near
public sub_65e9a0
public loc_65e9de
public loc_65e9ec
public loc_65ea10
public loc_65ea2e
public loc_65ea49
public loc_65ea4a
.text segment byte public use32 'CODE'
sub_65e9a0:
push edi
mov edi, dword ptr [esp + 8]
test edi, edi
je near ptr loc_65ea4a
push esi
mov esi, dword ptr [esp + 010h]
test esi, esi
je near ptr loc_65ea49
mov eax, dword ptr [edi + 0598h]
cmp eax, 7
jl near ptr loc_65ea49
cmp eax, 010h
jg short loc_65ea49
mov eax, dword ptr [esi + 0598h]
cmp eax, 7
jl short loc_65e9de
cmp eax, 010h
jle short loc_65e9ec
loc_65e9de:
push 0
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp esi, eax
jne short loc_65ea49
loc_65e9ec:
mov eax, dword ptr [esi + 0598h]
cmp eax, 7
jne short loc_65ea10
push 0
push 0
push 0
push 03F800000h
push 0
push 011h
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
pop esi
pop edi
ret
loc_65ea10:
cmp eax, 9
jne short loc_65ea2e
push 0
push 0
push 0
push 03F800000h
push 0
push 012h
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
pop esi
pop edi
ret
loc_65ea2e:
cmp eax, 0Eh
jne short loc_65ea49
push 0
push 0
push 0
push 03F800000h
push 0
push 013h
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
loc_65ea49:
pop esi
loc_65ea4a:
pop edi
ret
db 090h,090h,090h,090h
.text ends
end
