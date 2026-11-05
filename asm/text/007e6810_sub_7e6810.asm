.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInvalidChunkTy:byte
extern sub_7d3550:near
public sub_7e6810
public loc_7e6826
public loc_7e6839
public loc_7e684c
public loc_7e685f
public loc_7e686c
.text segment byte public use32 'CODE'
sub_7e6810:
mov ecx, dword ptr [esp + 8]
mov al, byte ptr [ecx]
cmp al, 029h
jb short loc_7e685f
cmp al, 07Ah
ja short loc_7e685f
cmp al, 05Ah
jbe short loc_7e6826
cmp al, 061h
jb short loc_7e685f
loc_7e6826:
mov al, byte ptr [ecx + 1]
cmp al, 029h
jb short loc_7e685f
cmp al, 07Ah
ja short loc_7e685f
cmp al, 05Ah
jbe short loc_7e6839
cmp al, 061h
jb short loc_7e685f
loc_7e6839:
mov al, byte ptr [ecx + 2]
cmp al, 029h
jb short loc_7e685f
cmp al, 07Ah
ja short loc_7e685f
cmp al, 05Ah
jbe short loc_7e684c
cmp al, 061h
jb short loc_7e685f
loc_7e684c:
mov al, byte ptr [ecx + 3]
cmp al, 029h
jb short loc_7e685f
cmp al, 07Ah
ja short loc_7e685f
cmp al, 05Ah
jbe short loc_7e686c
cmp al, 061h
jae short loc_7e686c
loc_7e685f:
mov dword ptr [esp + 8], offset aInvalidChunkTy
jmp near ptr sub_7d3550
loc_7e686c:
ret
db 090h,090h,090h
.text ends
end
