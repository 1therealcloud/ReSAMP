.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5397B0
public loc_5397c9
.text segment byte public use32 'CODE'
_sub_5397B0:
mov al, byte ptr [esp + 8]
test al, al
movsx eax, word ptr [esp + 4]
je short loc_5397c9
lea eax, [eax + eax*4]
lea eax, [ecx + eax*8]
or byte ptr [eax], 4
ret 8
loc_5397c9:
lea edx, [eax + eax*4]
lea eax, [ecx + edx*8]
and byte ptr [eax], 0FBh
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
