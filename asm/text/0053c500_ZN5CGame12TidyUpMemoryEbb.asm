.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern sub_7305e0:near
extern sub_730740:near
public _ZN5CGame12TidyUpMemoryEbb
public loc_53c52a
.text segment byte public use32 'CODE'
_ZN5CGame12TidyUpMemoryEbb:
push 0
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_53c52a
mov al, byte ptr [esp + 8]
test al, al
je short loc_53c52a
push 064h
call near ptr sub_7305e0
push 0C8h
call near ptr sub_730740
add esp, 8
loc_53c52a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
