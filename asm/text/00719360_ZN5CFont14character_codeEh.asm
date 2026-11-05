.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d5ad8:byte
public _ZN5CFont14character_codeEh
public loc_719372
.text segment byte public use32 'CODE'
_ZN5CFont14character_codeEh:
mov al, byte ptr [esp + 4]
cmp al, 080h
jb short loc_719372
movzx eax, al
mov al, byte ptr [eax*2 + unk_8d5ad8]
loc_719372:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
