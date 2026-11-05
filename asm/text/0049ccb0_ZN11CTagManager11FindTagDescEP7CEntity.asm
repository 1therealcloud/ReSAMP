.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_numTagsE:byte
extern _ZN11CTagManager10ms_tagDescE:byte
extern unk_a9a8b8:byte
public _ZN11CTagManager11FindTagDescEP7CEntity
public loc_49ccc0
public loc_49ccd0
public loc_49ccd3
.text segment byte public use32 'CODE'
_ZN11CTagManager11FindTagDescEP7CEntity:
mov eax, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
test eax, eax
je short loc_49ccd0
mov ecx, dword ptr [esp + 4]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_49ccc0:
mov edx, dword ptr [eax*8 + unk_a9a8b8]
dec eax
cmp edx, ecx
je short loc_49ccd3
test eax, eax
jne short loc_49ccc0
loc_49ccd0:
xor eax, eax
ret
loc_49ccd3:
lea eax, [eax*8 + _ZN11CTagManager10ms_tagDescE]
ret
db 090h,090h,090h,090h,090h
.text ends
end
