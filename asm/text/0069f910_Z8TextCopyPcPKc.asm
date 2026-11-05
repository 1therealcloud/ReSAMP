.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z8TextCopyPcPKc
public loc_69f920
public loc_69f92d
.text segment byte public use32 'CODE'
_Z8TextCopyPcPKc:
mov ecx, dword ptr [esp + 8]
mov al, byte ptr [ecx]
test al, al
je short loc_69f92d
mov edx, dword ptr [esp + 4]
mov edi, edi
loc_69f920:
inc ecx
mov byte ptr [edx], al
mov al, byte ptr [ecx]
inc edx
test al, al
jne short loc_69f920
mov byte ptr [edx], al
ret
loc_69f92d:
mov eax, dword ptr [esp + 4]
mov byte ptr [eax], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
