.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CrossProductRK7CVectorS1_:near
extern unk_858b8c:byte
public getPlantDensity
.text segment byte public use32 'CODE'
getPlantDensity:
sub esp, 024h
fld dword ptr [eax + 0Ch]
lea ecx, [esp + 018h]
fsub dword ptr [eax]
db 08Dh,054h,024h,00h ; lea edx, [esp]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 010h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [eax + 014h]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 020h]
fld dword ptr [eax + 018h]
fsub dword ptr [eax]
fstp dword ptr [esp + 0Ch]
fld dword ptr [eax + 01Ch]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 010h]
fld dword ptr [eax + 020h]
fsub dword ptr [eax + 8]
lea eax, [esp + 0Ch]
push eax
push ecx
fstp dword ptr [esp + 01Ch]
push edx
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fsqrt
fmul dword ptr ds:[unk_858b8c]
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
