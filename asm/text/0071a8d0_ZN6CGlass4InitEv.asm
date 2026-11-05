.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859040:byte
extern unk_8d5cd8:byte
extern unk_8d5cdc:byte
extern unk_8d5ce0:byte
extern unk_8d5ce4:byte
extern unk_8d5ce8:byte
extern unk_8d5cec:byte
extern unk_8d5cf0:byte
extern unk_8d5cf4:byte
extern unk_8d5cf8:byte
extern unk_8d5cfc:byte
extern unk_8d5d00:byte
extern unk_8d5d04:byte
extern unk_8d5d08:byte
extern unk_8d5d0c:byte
extern unk_8d5d10:byte
extern unk_8d5d14:byte
extern unk_8d5d18:byte
extern unk_8d5d1c:byte
extern unk_8d5d20:byte
extern unk_8d5d24:byte
extern unk_8d5d28:byte
extern unk_8d5d2c:byte
extern unk_8d5d30:byte
extern unk_8d5d34:byte
extern unk_8d5d38:byte
extern unk_8d5d3c:byte
extern unk_8d5d40:byte
extern unk_8d5d44:byte
extern unk_8d5d48:byte
extern unk_8d5d4c:byte
extern unk_c71b30:byte
extern unk_c71b34:byte
extern unk_c71b38:byte
extern unk_c71b3c:byte
extern unk_c71b40:byte
extern unk_c71b44:byte
extern unk_c71b48:byte
extern unk_c71b4c:byte
extern unk_c71b50:byte
extern unk_c71b54:byte
extern unk_c71c65:byte
extern unk_c73015:byte
public _ZN6CGlass4InitEv
public loc_71a8d5
.text segment byte public use32 'CODE'
_ZN6CGlass4InitEv:
mov eax, offset unk_c71c65
loc_71a8d5:
mov byte ptr [eax], 0
add eax, 070h
cmp eax, offset unk_c73015
jl short loc_71a8d5
fld dword ptr ds:[unk_8d5cd8]
fadd dword ptr ds:[unk_8d5ce0]
fadd dword ptr ds:[unk_8d5ce8]
fmul dword ptr ds:[unk_859040]
fstp dword ptr ds:[unk_c71b30]
fld dword ptr ds:[unk_8d5cdc]
fadd dword ptr ds:[unk_8d5ce4]
fadd dword ptr ds:[unk_8d5cec]
fmul dword ptr ds:[unk_859040]
fstp dword ptr ds:[unk_c71b34]
fld dword ptr ds:[unk_8d5d00]
fadd dword ptr ds:[unk_8d5cf8]
fadd dword ptr ds:[unk_8d5cf0]
fmul dword ptr ds:[unk_859040]
fstp dword ptr ds:[unk_c71b38]
fld dword ptr ds:[unk_8d5d04]
fadd dword ptr ds:[unk_8d5cfc]
fadd dword ptr ds:[unk_8d5cf4]
fmul dword ptr ds:[unk_859040]
fstp dword ptr ds:[unk_c71b3c]
fld dword ptr ds:[unk_8d5d18]
fadd dword ptr ds:[unk_8d5d10]
fadd dword ptr ds:[unk_8d5d08]
fmul dword ptr ds:[unk_859040]
fstp dword ptr ds:[unk_c71b40]
fld dword ptr ds:[unk_8d5d1c]
fadd dword ptr ds:[unk_8d5d14]
fadd dword ptr ds:[unk_8d5d0c]
fmul dword ptr ds:[unk_859040]
fstp dword ptr ds:[unk_c71b44]
fld dword ptr ds:[unk_8d5d30]
fadd dword ptr ds:[unk_8d5d28]
fadd dword ptr ds:[unk_8d5d20]
fmul dword ptr ds:[unk_859040]
fstp dword ptr ds:[unk_c71b48]
fld dword ptr ds:[unk_8d5d34]
fadd dword ptr ds:[unk_8d5d2c]
fadd dword ptr ds:[unk_8d5d24]
fmul dword ptr ds:[unk_859040]
fstp dword ptr ds:[unk_c71b4c]
fld dword ptr ds:[unk_8d5d48]
fadd dword ptr ds:[unk_8d5d40]
fadd dword ptr ds:[unk_8d5d38]
fmul dword ptr ds:[unk_859040]
fstp dword ptr ds:[unk_c71b50]
fld dword ptr ds:[unk_8d5d4c]
fadd dword ptr ds:[unk_8d5d44]
fadd dword ptr ds:[unk_8d5d3c]
fmul dword ptr ds:[unk_859040]
fstp dword ptr ds:[unk_c71b54]
ret
db 090h
.text ends
end
