.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7857fd
public loc_78582a
public loc_78582f
public loc_78583c
public loc_785841
public loc_785843
.text segment byte public use32 'CODE'
sub_7857fd:
mov eax, dword ptr [esp + 0Ch]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov edx, dword ptr [eax + edx*4]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [ecx]
push esi
mov esi, dword ptr [edx]
cmp eax, esi
jb short loc_78582a
ja short loc_78583c
fld qword ptr [ecx + 010h]
fcomp qword ptr [edx + 010h]
fnstsw ax
test ah, 5
jp short loc_78582f
loc_78582a:
or eax, 0FFFFFFFFh
jmp short loc_785843
loc_78582f:
fld qword ptr [ecx + 010h]
fcomp qword ptr [edx + 010h]
fnstsw ax
test ah, 041h
jne short loc_785841
loc_78583c:
xor eax, eax
inc eax
jmp short loc_785843
loc_785841:
xor eax, eax
loc_785843:
pop esi
ret 0Ch
.text ends
end
