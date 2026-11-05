.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GridRefList:byte
extern atoi:near
public _ZN8CGridRef18GetArtistBugstarIDEhh
public loc_71d6a0
.text segment byte public use32 'CODE'
_ZN8CGridRef18GetArtistBugstarIDEhh:
mov al, byte ptr [esp + 4]
cmp al, 0Ah
jae short loc_71d6a0
mov cl, byte ptr [esp + 8]
cmp cl, 0Ah
jae short loc_71d6a0
movzx eax, al
movzx ecx, cl
lea eax, [eax + eax*4]
lea edx, [ecx + eax*2]
shl edx, 5
add edx, offset GridRefList
push edx
call near ptr atoi
add esp, 4
ret
loc_71d6a0:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
