.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _Z31DoesInfiniteLineCrossFiniteLineffffffff
public loc_71db79
.text segment byte public use32 'CODE'
_Z31DoesInfiniteLineCrossFiniteLineffffffff:
fld dword ptr [esp + 4]
fsub dword ptr [esp + 014h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 8]
fsub dword ptr [esp + 018h]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 014h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 018h]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fmulp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_71db79
mov eax, 1
ret
loc_71db79:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
