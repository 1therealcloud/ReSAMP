.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_859a94:byte
extern unk_865060:byte
public _ZN8CGridRef19GetGridRefPositionsE7CVectorPhS1_
.text segment byte public use32 'CODE'
_ZN8CGridRef19GetGridRefPositionsE7CVectorPhS1_:
fld dword ptr [esp + 4]
fadd dword ptr ds:[unk_859a94]
fmul dword ptr ds:[unk_865060]
call near ptr __ftol2
fld dword ptr [esp + 8]
fadd dword ptr ds:[unk_859a94]
mov ecx, dword ptr [esp + 010h]
mov byte ptr [ecx], al
fmul dword ptr ds:[unk_865060]
call near ptr __ftol2
mov dl, 9
sub dl, al
mov eax, dword ptr [esp + 014h]
mov byte ptr [eax], dl
ret
db 090h,090h,090h,090h,090h
.text ends
end
