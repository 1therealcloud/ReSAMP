.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern __rwSqrt:near
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858fe4:byte
extern unk_85f0a0:byte
extern unk_874e64:byte
extern unk_874e68:byte
extern unk_874e6c:byte
extern unk_874e70:byte
extern unk_874e74:byte
extern unk_874e78:byte
extern unk_874e7c:byte
extern unk_874e80:byte
extern unk_874e84:byte
extern unk_874e88:byte
extern unk_874e8c:byte
extern unk_874e90:byte
public _RpLightGetConeAngle
public loc_751b10
public loc_751b18
public loc_751b32
public loc_751baa
public loc_751c53
.text segment byte public use32 'CODE'
_RpLightGetConeAngle:
push ecx
mov eax, dword ptr [esp + 8]
fld dword ptr [eax + 028h]
fchs
fstp dword ptr [esp + 8]
mov ecx, dword ptr [esp + 8]
mov eax, ecx
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
and eax, 07FFFFFFFh
cmp eax, 03F800000h
jl short loc_751b18
test ecx, ecx
jle short loc_751b10
fld dword ptr ds:[fZero]
pop ecx
ret
loc_751b10:
fld dword ptr ds:[_Pi]
pop ecx
ret
loc_751b18:
cmp eax, 03F000000h
jge near ptr loc_751baa
cmp eax, 023000000h
jg short loc_751b32
fld dword ptr ds:[unk_858fe4]
pop ecx
ret
loc_751b32:
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fld dword ptr ds:[unk_874e90]
fmul st(0), st(1)
fadd dword ptr ds:[unk_874e8c]
fmul st(0), st(1)
fsub dword ptr ds:[unk_874e88]
fmul st(0), st(1)
fadd dword ptr ds:[unk_874e84]
fmul st(0), st(1)
fsub dword ptr ds:[unk_874e80]
fmul st(0), st(1)
fadd dword ptr ds:[unk_85f0a0]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_874e7c]
fsub dword ptr ds:[unk_874e78]
fmul st(0), st(2)
fadd dword ptr ds:[unk_874e74]
fmul st(0), st(2)
fsub dword ptr ds:[unk_874e70]
fmul st(0), st(2)
fadd dword ptr ds:[fOne]
fdivp st(1), st(0)
fmul dword ptr [esp + 8]
fsubr dword ptr ds:[unk_874e6c]
fsubr dword ptr [esp + 8]
fsubr dword ptr ds:[unk_874e68]
fstp st(1)
pop ecx
ret
loc_751baa:
test ecx, ecx
jge near ptr loc_751c53
fld dword ptr [esp + 8]
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 8]
mov edx, dword ptr [esp + 8]
push edx
call near ptr __rwSqrt
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_874e90]
add esp, 4
fadd dword ptr ds:[unk_874e8c]
fmul dword ptr [esp + 8]
fsub dword ptr ds:[unk_874e88]
fmul dword ptr [esp + 8]
fadd dword ptr ds:[unk_874e84]
fmul dword ptr [esp + 8]
fsub dword ptr ds:[unk_874e80]
fmul dword ptr [esp + 8]
fadd dword ptr ds:[unk_85f0a0]
fmul dword ptr [esp + 8]
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_874e7c]
fsub dword ptr ds:[unk_874e78]
fmul dword ptr [esp + 8]
fadd dword ptr ds:[unk_874e74]
fmul dword ptr [esp + 8]
fsub dword ptr ds:[unk_874e70]
fmul dword ptr [esp + 8]
fadd dword ptr ds:[fOne]
fdivp st(1), st(0)
fmul st(0), st(1)
fsub dword ptr ds:[unk_874e6c]
faddp st(1), st(0)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[unk_874e64]
pop ecx
ret
loc_751c53:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 8]
mov eax, dword ptr [esp + 8]
push eax
call near ptr __rwSqrt
fld st(0)
fstp dword ptr [esp + 4]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_874e90]
mov ecx, dword ptr [esp + 4]
add esp, 4
and ecx, 0FFFFF000h
fadd dword ptr ds:[unk_874e8c]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
fmul dword ptr [esp + 8]
fsub dword ptr ds:[unk_874e88]
fmul dword ptr [esp + 8]
fadd dword ptr ds:[unk_874e84]
fmul dword ptr [esp + 8]
fsub dword ptr ds:[unk_874e80]
fmul dword ptr [esp + 8]
fadd dword ptr ds:[unk_85f0a0]
fmul dword ptr [esp + 8]
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_874e7c]
fsub dword ptr ds:[unk_874e78]
fmul dword ptr [esp + 8]
fadd dword ptr ds:[unk_874e74]
fmul dword ptr [esp + 8]
fsub dword ptr ds:[unk_874e70]
fmul dword ptr [esp + 8]
fadd dword ptr ds:[fOne]
fdivp st(1), st(0)
fmul st(0), st(1)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fsubr dword ptr [esp + 8]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fadd st(0), st(3)
fdivp st(1), st(0)
faddp st(1), st(0)
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp st(1)
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
