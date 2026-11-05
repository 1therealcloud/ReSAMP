.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c71a84:byte
extern unk_c71a85:byte
extern unk_c71a86:byte
extern unk_c71a87:byte
public _ZN5CFont18SetBackgroundColorE5CRGBA
.text segment byte public use32 'CODE'
_ZN5CFont18SetBackgroundColorE5CRGBA:
mov eax, dword ptr [esp + 4]
mov byte ptr ds:[unk_c71a84], al
mov byte ptr ds:[unk_c71a85], ah
shr eax, 010h
mov byte ptr ds:[unk_c71a86], al
mov byte ptr ds:[unk_c71a87], ah
ret
db 090h,090h
.text ends
end
