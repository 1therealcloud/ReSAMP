.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859a94:byte
extern unk_859a98:byte
public _sub_44D930
.text segment byte public use32 'CODE'
_sub_44D930:
fild dword ptr [esp + 4]
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a98]
fsub dword ptr ds:[unk_859a94]
fstp dword ptr [eax]
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_859a98]
fsub dword ptr ds:[unk_859a94]
fstp dword ptr [ecx]
ret 010h
db 090h
.text ends
end
