.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_859a8c:byte
extern unk_859a90:byte
public dummy_44D890
public loc_44d8b9
.text segment byte public use32 'CODE'
dummy_44D890:
fld dword ptr [esp + 4]
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and eax, ecx
cmp eax, 7
jl short loc_44d8b9
mov eax, 7
loc_44d8b9:
ret 4
db 090h,090h,090h,090h
.text ends
end
