.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ExtraBlocksX:byte
extern ExtraBlocksY:byte
extern NumExtraBlocks:byte
extern __ftol2:near
extern _ceil:near
extern _floor:near
public _ZN10CWorldScan23SetExtraRectangleToScanEffff
public loc_72d614
public loc_72d650
public loc_72d685
public loc_72d6a6
.text segment byte public use32 'CODE'
_ZN10CWorldScan23SetExtraRectangleToScanEffff:
fld dword ptr [esp + 4]
push edi
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 014h]
fstp qword ptr [esp]
mov edi, eax
call near ptr _ceil
add esp, 8
call near ptr __ftol2
cmp edi, eax
jge near ptr loc_72d6a6
push esi
loc_72d614:
fld dword ptr [esp + 014h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 020h]
fstp qword ptr [esp]
mov esi, eax
call near ptr _ceil
add esp, 8
call near ptr __ftol2
cmp esi, eax
jge short loc_72d685
jmp short loc_72d650
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
jmp short loc_72d650
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_72d650:
mov eax, dword ptr ds:[NumExtraBlocks]
fld dword ptr [esp + 018h]
mov dword ptr [eax*4 + ExtraBlocksX], esi
mov dword ptr [eax*4 + ExtraBlocksY], edi
inc eax
sub esp, 8
fstp qword ptr [esp]
mov dword ptr ds:[NumExtraBlocks], eax
inc esi
call near ptr _ceil
add esp, 8
call near ptr __ftol2
cmp esi, eax
jl short loc_72d650
loc_72d685:
fld dword ptr [esp + 010h]
sub esp, 8
fstp qword ptr [esp]
inc edi
call near ptr _ceil
add esp, 8
call near ptr __ftol2
cmp edi, eax
jl near ptr loc_72d614
pop esi
loc_72d6a6:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
