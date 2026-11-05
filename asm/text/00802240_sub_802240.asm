.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern entriesPerBlock:byte
extern numBlocksToPreallocate:byte
public sub_802240
.text segment byte public use32 'CODE'
sub_802240:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[entriesPerBlock], eax
mov dword ptr ds:[numBlocksToPreallocate], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
