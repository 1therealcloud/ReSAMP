.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___doserrno:near
extern __errno:near
extern unk_c9c2fc:byte
extern unk_c9c300:byte
public __get_osfhandle
public loc_833d56
.text segment byte public use32 'CODE'
__get_osfhandle:
mov eax, dword ptr [esp + 4]
cmp eax, dword ptr ds:[unk_c9c2fc]
jae short loc_833d56
mov ecx, eax
and eax, 01Fh
sar ecx, 5
mov ecx, dword ptr [ecx*4 + unk_c9c300]
lea eax, [eax + eax*8]
lea eax, [ecx + eax*4]
test byte ptr [eax + 4], 1
je short loc_833d56
mov eax, dword ptr [eax]
ret
loc_833d56:
call near ptr __errno
mov dword ptr [eax], 9
call near ptr ___doserrno
and dword ptr [eax], 0
or eax, 0FFFFFFFFh
ret
.text ends
end
