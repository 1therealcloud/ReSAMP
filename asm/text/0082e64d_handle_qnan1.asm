.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ctrlfp:near
extern __errno:near
extern __umatherr:near
extern unk_8e3ae0:byte
public __handle_qnan1
public loc_82e681
.text segment byte public use32 'CODE'
__handle_qnan1:
push ebp
mov ebp, esp
cmp dword ptr ds:[unk_8e3ae0], 0
jne short loc_82e681
push dword ptr [ebp + 014h]
fld qword ptr [ebp + 0Ch]
sub esp, 018h
fstp qword ptr [esp + 010h]
fldz
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 0Ch]
fstp qword ptr [esp]
push dword ptr [ebp + 8]
push 1
call near ptr __umatherr
add esp, 024h
pop ebp
ret
loc_82e681:
call near ptr __errno
push 0FFFFh
push dword ptr [ebp + 014h]
mov dword ptr [eax], 021h
call near ptr __ctrlfp
fld qword ptr [ebp + 0Ch]
pop ecx
pop ecx
pop ebp
ret
.text ends
end
