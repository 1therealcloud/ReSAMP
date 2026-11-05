.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_698680
public loc_69868e
public loc_6986a5
public loc_6986bc
public loc_6986d3
public loc_6986d5
.text segment byte public use32 'CODE'
sub_698680:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
xor bl, bl
test esi, esi
je short loc_69868e
mov bl, 1
loc_69868e:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 03FBh
jl short loc_6986a5
cmp eax, 03FDh
jg short loc_6986a5
mov bl, 4
loc_6986a5:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 03FBh
jl short loc_6986bc
cmp eax, 03FDh
jg short loc_6986bc
mov bl, 2
loc_6986bc:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 03FBh
jl short loc_6986d3
cmp eax, 03FDh
mov al, 4
jle short loc_6986d5
loc_6986d3:
mov al, bl
loc_6986d5:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
