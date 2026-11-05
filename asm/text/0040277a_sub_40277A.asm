.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e752:byte
extern unk_c9e86e:byte
extern unk_c9e872:byte
extern unk_c9e87a:byte
extern unk_c9e8c5:byte
extern unk_c9e9ae:byte
public _sub_40277A
public loc_40278e
public loc_4027cb
.text segment byte public use32 'CODE'
_sub_40277A:
pushad
cmp dword ptr ds:[unk_c9e9ae], 1
je short loc_40278e
push ecx
push edx
call dword ptr ds:[unk_c9e752]
jmp short loc_4027cb
loc_40278e:
push edx
push ecx
lea eax, ds:[unk_c9e8c5]
push 0
push 080h
push 3
push 0
push 0
push 0C0000000h
push eax
call dword ptr ds:[unk_c9e872]
pop ecx
pop edx
push eax
push 0
push 0
push ecx
push edx
push 0
push 0
push 4
push eax
call dword ptr ds:[unk_c9e87a]
call dword ptr ds:[unk_c9e86e]
loc_4027cb:
popad
ret
.text ends
end
