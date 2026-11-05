.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed3SayEtjfhhh:near
extern _ZNK4CPed8IsPlayerEv:near
public sub_65e860
public loc_65e892
public loc_65e8a1
public loc_65e8c5
public loc_65e901
public loc_65e91f
public loc_65e93d
public loc_65e95b
public loc_65e979
public loc_65e98f
public loc_65e990
.text segment byte public use32 'CODE'
sub_65e860:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0598h]
cmp eax, 7
jl near ptr loc_65e990
cmp eax, 010h
jg near ptr loc_65e990
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 0598h]
cmp eax, 7
jl short loc_65e892
cmp eax, 010h
jle short loc_65e8a1
loc_65e892:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_65e98f
loc_65e8a1:
mov eax, dword ptr [edi + 0598h]
cmp eax, 7
jne short loc_65e8c5
push 0
push 0
push 0
push 03F800000h
push 0
push 1
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
pop esi
ret
loc_65e8c5:
cmp eax, 8
je near ptr loc_65e979
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_65e979
mov eax, dword ptr [edi + 0598h]
cmp eax, 0Ah
jne short loc_65e901
push 0
push 0
push 0
push 03F800000h
push 0
push 7
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
pop esi
ret
loc_65e901:
cmp eax, 0Bh
jne short loc_65e91f
push 0
push 0
push 0
push 03F800000h
push 0
push 8
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
pop esi
ret
loc_65e91f:
cmp eax, 0Ch
jne short loc_65e93d
push 0
push 0
push 0
push 03F800000h
push 0
push 6
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
pop esi
ret
loc_65e93d:
cmp eax, 0Dh
jne short loc_65e95b
push 0
push 0
push 0
push 03F800000h
push 0
push 5
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
pop esi
ret
loc_65e95b:
cmp eax, 0Eh
jne short loc_65e98f
push 0
push 0
push 0
push 03F800000h
push 0
push 3
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
pop esi
ret
loc_65e979:
push 0
push 0
push 0
push 03F800000h
push 0
push 4
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
loc_65e98f:
pop edi
loc_65e990:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
