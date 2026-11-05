.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern fZero:byte
extern unk_8599d0:byte
extern unk_871e64:byte
public _sub_6D4010
public loc_6d402e
public loc_6d4047
public loc_6d406b
public loc_6d4085
.text segment byte public use32 'CODE'
_sub_6D4010:
fld dword ptr [esp + 4]
push esi
fcomp dword ptr ds:[fZero]
mov esi, ecx
fnstsw ax
test ah, 5
jp short loc_6d402e
mov dword ptr [esp + 8], 0
jmp short loc_6d4047
loc_6d402e:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_871e64]
fnstsw ax
test ah, 041h
jne short loc_6d4047
mov dword ptr [esp + 8], 0417F0000h
loc_6d4047:
mov eax, dword ptr [esi + 0594h]
cmp eax, 4
jne short loc_6d406b
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_8599d0]
call near ptr __ftol2
mov byte ptr [esi + 09D8h], al
pop esi
ret 4
loc_6d406b:
cmp eax, 3
jne short loc_6d4085
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_8599d0]
call near ptr __ftol2
mov byte ptr [esi + 0A10h], al
loc_6d4085:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
