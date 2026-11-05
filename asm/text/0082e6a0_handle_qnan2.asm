.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ctrlfp:near
extern __errno:near
extern __umatherr:near
extern unk_8e3ae0:byte
public __handle_qnan2
public loc_82e6e0
.text segment byte public use32 'CODE'
__handle_qnan2:
push ebp
mov ebp, esp
push ecx
push ecx
cmp dword ptr ds:[unk_8e3ae0], 0
fld qword ptr [ebp + 0Ch]
fadd qword ptr [ebp + 014h]
fstp qword ptr [ebp - 8]
jne short loc_82e6e0
push dword ptr [ebp + 01Ch]
fld qword ptr [ebp - 8]
sub esp, 018h
fstp qword ptr [esp + 010h]
fld qword ptr [ebp + 014h]
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 0Ch]
fstp qword ptr [esp]
push dword ptr [ebp + 8]
push 1
call near ptr __umatherr
add esp, 024h
leave
ret
loc_82e6e0:
call near ptr __errno
push 0FFFFh
push dword ptr [ebp + 01Ch]
mov dword ptr [eax], 021h
call near ptr __ctrlfp
fld qword ptr [ebp - 8]
pop ecx
pop ecx
leave
ret
.text ends
end
