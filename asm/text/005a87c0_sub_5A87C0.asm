.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858c54:byte
extern unk_858fe8:byte
public _sub_5A87C0
public loc_5a87dd
.text segment byte public use32 'CODE'
_sub_5A87C0:
fld dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858fe8]
mov eax, dword ptr [esi]
fild dword ptr [esi]
test eax, eax
jge short loc_5a87dd
fadd dword ptr ds:[unk_858c54]
loc_5a87dd:
faddp st(1), st(0)
call near ptr __ftol2
mov dword ptr [esi], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
