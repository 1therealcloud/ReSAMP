.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RsGlobal:byte
extern _GtaAppName:byte
extern _Z12psInitializev:near
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c1704c:byte
extern unk_c17050:byte
extern unk_c17058:byte
extern unk_c1705c:byte
extern unk_c17060:byte
extern unk_c17064:byte
extern unk_c17068:byte
extern unk_c1706c:byte
extern unk_c17070:byte
extern unk_c17074:byte
extern unk_c17078:byte
public _Z12RsInitializev
.text segment byte public use32 'CODE'
_Z12RsInitializev:
xor eax, eax
mov dword ptr ds:[RsGlobal], offset _GtaAppName
mov dword ptr ds:[unk_c17044], 0280h
mov dword ptr ds:[unk_c17048], 01E0h
mov dword ptr ds:[unk_c1704c], 01Eh
mov dword ptr ds:[unk_c17050], eax
mov dword ptr ds:[unk_c17058], eax
mov dword ptr ds:[unk_c17060], eax
mov dword ptr ds:[unk_c1705c], eax
mov dword ptr ds:[unk_c17064], 1
mov dword ptr ds:[unk_c1706c], eax
mov dword ptr ds:[unk_c17068], eax
mov dword ptr ds:[unk_c17070], 2
mov dword ptr ds:[unk_c17078], eax
mov dword ptr ds:[unk_c17074], eax
jmp near ptr _Z12psInitializev
db 090h,090h,090h,090h,090h
.text ends
end
