.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern __ftol2:near
extern unk_859a94:byte
extern unk_865060:byte
public _ZN8CGridRef19GetGridRefPositionsEPhS0_
.text segment byte public use32 'CODE'
_ZN8CGridRef19GetGridRefPositionsEPhS0_:
sub esp, 024h
lea eax, [esp + 0Ch]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
lea ecx, [esp + 020h]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 010h], edx
fld dword ptr [esp + 010h]
fadd dword ptr ds:[unk_859a94]
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
fmul dword ptr ds:[unk_865060]
call near ptr __ftol2
fld dword ptr [esp + 014h]
fadd dword ptr ds:[unk_859a94]
mov ecx, dword ptr [esp + 038h]
mov byte ptr [ecx], al
fmul dword ptr ds:[unk_865060]
call near ptr __ftol2
mov dl, 9
sub dl, al
mov eax, dword ptr [esp + 03Ch]
mov byte ptr [eax], dl
add esp, 034h
ret
db 090h,090h,090h
.text ends
end
